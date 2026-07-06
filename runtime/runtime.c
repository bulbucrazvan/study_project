#include <inttypes.h> // for int64_t typedefs
#include <stdbool.h>  // C-booleans are a typedef to int
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>    // for debug printing
#include <stdlib.h>   // For malloc
#include <string.h>   // For memcpy
#include <threads.h>

// –– I/O Operations –––––––––––––––––––––––––––––––––––––––––––––––––––––––––––

void print_int64(int64_t x) {
    printf("%" PRId64 "\n", x);
}

int64_t input_int64() {
    int64_t x;
    int c;

    do {
        if (scanf("%" SCNd64, &x) == 1) 
            break; 

        while ((c = getchar()) != '\n' && c != EOF);
    } while (1);

    return x;
}

// –– Garbage Collector: API –––––––––––––––––––––––––––––––––––––––––––––––––––

// first free word on from-space
int64_t* gc_free_ptr;       

// first word after from-space
int64_t* gc_fromspace_end;  

void gc_init(
  // stack pointer at begin of main
  int64_t* stack_begin,   
  // initial size of from-/to-space in 64bit-words
  uint64_t heap_size      
);

void gc_collect(
  // current stack pointer
  int64_t* stack_end,       
  // to reallocate from-/to-space, if collection didn't free enough space
  uint64_t requested_words
);

// DEBUG PRINTING
//
// Compiling with the DEBUG preprocessor symbol (passing -D DEBUG to
// gcc) makes the garbage collector print debug information while it
// is running.

// -- Continuations : API -----------------------------------------------------

#define NR_CALLEE_SAVED 11
#define CONT_SIZE 4
#define DELIM_CONT_SIZE 3

typedef struct {
  int64_t* return_sp;
  int64_t* return_fp;
  uint64_t return_val;
  uint64_t stack_size;
  int64_t* stack_copy;
} continuation;

typedef struct {
  uint64_t nr_frames;
  int64_t* shift_ra;
  uint64_t stack_size;
  int64_t* callee_saved_registers;
  int64_t* stack_copy;
  int64_t* stack_frame_sizes;
} delimited_continuation;

struct reset_context {
  int64_t* cur_boundary_sp;
  int64_t* cur_boundary_fp;
  int64_t* cur_boundary_ra;
  struct reset_context *prev;
} *rt_reset_context;

int64_t* rt_capture_cont(int64_t* sp, int64_t* fp);

int64_t* rt_invoke_cont(int64_t* cont, uint64_t arg);

int64_t* rt_create_stack_trampoline(int64_t* current_sp, int64_t* stored_sp);

int64_t* rt_capture_delimited_cont(int64_t* shift_fp, int64_t* shift_sp, int64_t* shift_ra);

// int64_t* rt_invoke_delimited_cont(int64_t* cont, int64_t* cur_sp);

void rt_push_reset_delimiter(int64_t* reset_fp, int64_t* reset_sp, int64_t* ra);

void rt_pop_reset_delimiter();

void rt_print_stack(int64_t* sp);
// –– Garbage Collector: Implementation ––––––––––––––––––––––––––––––––––––––––

#ifdef DEBUG
  #define printf_if_debug(...) \
    do { \
      printf(__VA_ARGS__); \
      fflush(stdout); \
    } while (0)
  #define printf_if_debug_info(...) \
    do { \
      printf(__VA_ARGS__); \
      fflush(stdout); \
    } while (0)
#else
    #ifdef DEBUG_INFO
      #define printf_if_debug_info(...) \
        do { \
          printf(__VA_ARGS__); \
          fflush(stdout); \
        } while (0)
      #define printf_if_debug(...)
    #else
      #define printf_if_debug(...)
      #define printf_if_debug_info(...)
    #endif
#endif

void* malloc_safe(uint64_t num_bytes) {
  void* p = malloc(num_bytes);
  if (p == NULL) {
    printf("PANIC: Garbage collector ran out of memory.\n");
    exit(1);
  }
  return p;
}

int64_t* gc_fromspace_begin;

int64_t* gc_tospace_begin;
int64_t* gc_tospace_end;

int64_t* gc_stack_begin;

void gc_init(
  int64_t* stack_begin,   
  uint64_t heap_size      
) {
  printf_if_debug_info("\n–––––––––– gc_init ––––––––––\n");
  printf_if_debug_info("Initial space size in words: %" PRIu64 "\n", heap_size);

  rt_reset_context = malloc_safe(sizeof(struct reset_context));
  gc_stack_begin = stack_begin;

  gc_fromspace_begin = malloc_safe(heap_size * 8);
  gc_fromspace_end = gc_fromspace_begin + heap_size;

  gc_tospace_begin = malloc_safe(heap_size * 8);
  gc_tospace_end = gc_tospace_begin + heap_size;

  gc_free_ptr = gc_fromspace_begin;
  printf_if_debug_info("gc_fromspace_begin: %lu\n", (uint64_t)gc_fromspace_begin);
  printf_if_debug_info("gc_tospace_begin: %lu\n", (uint64_t)gc_tospace_begin);
  printf_if_debug_info("rt_reset_context: %lu\n", (uint64_t)rt_reset_context);
  printf_if_debug_info("––––––––––––––––––––––––––––––\n");
} 

bool gc_contains_heap_ptr(int64_t* p) {
  return *p & 1;
}

bool gc_is_forwarded(int64_t* p) {
  return *p & 1;
}

int64_t* gc_remove_ptr_tag(int64_t* p) {
  return (int64_t*) (((int8_t*) p) - 1);
}

int64_t* gc_add_ptr_tag(int64_t* p) {
  return (int64_t*) (((int8_t*) p) + 1);
}

// Copies an object to wherever free_ptr points to and increases free_ptr.
// Updates the pointer to the object to the new location.
void gc_copy_if_heap_ptr(int64_t* p) {
  printf_if_debug("  PTR: %" PRIu64 "\n", (uint64_t) p);
  // Check if p points to a heap-pointer
  if (gc_contains_heap_ptr(p)) {
    // p is actually a pointer to a tagged heap pointer, e.g. a
    // pointer to a stack location that contains a tagged heap pointer.
    int64_t** object_ptr_ptr = (int64_t**) p;

    // To retrieve the actual heap pointer, we need to get the tagged
    // heap pointer and remove the tag.
    int64_t* object_ptr = gc_remove_ptr_tag(*object_ptr_ptr);
    printf_if_debug("    OBJ PTR: %" PRIu64 "\n", (uint64_t) *object_ptr_ptr); 
    printf_if_debug("    OBJ PTR: %" PRIu64 " -> %" PRIu64 "\n", (uint64_t) object_ptr, (uint64_t)*object_ptr);
   
    // Check if the meta data has the forwarding bit set
    if (gc_is_forwarded(object_ptr)) {
      printf_if_debug("    heap ptr: object already copied\n");
      // In this case, the meta data is the forwarding pointer with the
      // tag bit set to 1. We do not need to set the tag bit to 0,
      // because we need to store a tagged pointer anyways (the tag now
      // just means "heap ptr" instead of "forwarded").
      *object_ptr_ptr = (int64_t*) *object_ptr;
      printf_if_debug("    copied to: %lu; md: %lu\n", (uint64_t)object_ptr_ptr, (uint64_t)*object_ptr);
    } else {
      // In this case, the meta data contains the number of words after
      // the meta data.  We rightshift to remove the 0 tag bit, and add
      // 1 to account for the meta data itself.
      uint64_t word_len = 1 + (((uint64_t) *object_ptr) >> 1);

      printf_if_debug("    heap ptr: copying object of %" PRIu64 " words...\n", word_len);
      /* printf_if_debug("    %d\n", (object_ptr < gc_fromspace_end && object_ptr >= gc_fromspace_begin)); */
      // Copy all the bytes of the object
      int64_t* new_object_ptr = gc_free_ptr;
      uint64_t num_bytes = word_len * 8;
      memcpy(new_object_ptr, object_ptr, num_bytes);

      // Add forwarding pointer to old object.
      *object_ptr = (uint64_t) gc_add_ptr_tag(new_object_ptr);

      // Move the free_ptr up by how many bytes we used.
      gc_free_ptr += word_len;

      // Adjust the pointer, which previously pointed to the
      // from-space object, to point to the new to-space object.
      // Note that we need to add a tag to new_object_ptr,
      // because it is also a heap pointer.
      *object_ptr_ptr = gc_add_ptr_tag(new_object_ptr);
      printf_if_debug("    heap ptr: object %" PRIu64 " -> %" PRIu64 "\n", (uint64_t)object_ptr, (uint64_t)*object_ptr_ptr);
    }
  } else {
    printf_if_debug("    no heap ptr of value: %" PRIu64 " or %lu\n", *p >> 1, *p);
      /* printf_if_debug("    %" PRIu64 "\n", (uint64_t) (gc_stack_begin - p)); */
  }
}

void gc_copy_and_swap_spaces(
  int64_t* stack_end
) {
  printf_if_debug("from begin: %d\n", gc_fromspace_begin);
  printf_if_debug("from end:   %d\n", gc_fromspace_end);
  printf_if_debug("to begin:   %d\n", gc_tospace_begin);
  printf_if_debug("to end:     %d\n", gc_tospace_end);
  printf_if_debug("free_ptr:   %d\n", gc_free_ptr);

  printf_if_debug("Starting heap:\n");
  for (int64_t* p = gc_fromspace_begin; p < gc_free_ptr; ++p) {
    printf_if_debug("  PTR: %" PRIu64 " --> %" PRIu64 "\n", (uint64_t) p, (uint64_t)*p);
  }

  gc_free_ptr = gc_tospace_begin;

  printf_if_debug("Scanning stack...\n");
  // Stack grows upwards!
  for (int64_t* p = gc_stack_begin - 1; p >= stack_end; --p) {
    gc_copy_if_heap_ptr(p);
  }

  printf_if_debug("Scanning to-space...\n");
  printf_if_debug("  to begin: %d\n", gc_tospace_begin);
  printf_if_debug("  free_ptr: %d\n", gc_free_ptr);
  // Note that gc_free_ptr in the for-loop condition might
  // increase while the for-loop is running due to the calls to
  // gc_copy_object. This is by design!
  for (int64_t* p = gc_tospace_begin; p < gc_free_ptr; ++p) {
    gc_copy_if_heap_ptr(p);
  }

  // Swap from-space and to-space
  int64_t* tmp_begin = gc_fromspace_begin;
  int64_t* tmp_end = gc_fromspace_end;
  gc_fromspace_begin = gc_tospace_begin;
  gc_fromspace_end = gc_tospace_end;
  gc_tospace_begin = tmp_begin;
  gc_tospace_end = tmp_end;

  printf_if_debug("Resulting heap:\n");
  for (int64_t* p = gc_fromspace_begin; p < gc_free_ptr; ++p) {
    printf_if_debug("  PTR: %" PRIu64 " --> %" PRIu64 "\n", (uint64_t) p, (uint64_t)*p);
  }
  // size_t tospace_size = (char*)gc_tospace_end - (char*)gc_tospace_begin;
  // memset((void*)gc_tospace_begin, 0, tospace_size);
  // for (volatile int64_t* p = gc_tospace_begin; p <= gc_tospace_end; p++) {
  //   *p = 0;
  // };
  // printf("gc: %lu %lu\n", (uint64_t)gc_tospace_begin, (uint64_t)gc_tospace_end);
  // printf_if_debug("Zeroed out to_space of %lu bytes\n", tospace_size);
}

void gc_collect(
  int64_t* stack_end,
  uint64_t requested_words
) {
  printf_if_debug_info("\n–––––––––– gc_collect ––––––––––\n");
  // Copy from-space to to-space and swap
  gc_copy_and_swap_spaces(stack_end);

  // If garbage collection did not free enough memory, reallocate
  // from- and to-space.
  if (gc_free_ptr + requested_words >= gc_fromspace_end) {
    // Compute new space size
    uint64_t cur_space_words = gc_fromspace_end - gc_fromspace_begin;
    uint64_t new_space_words = cur_space_words;
    while (new_space_words < cur_space_words + requested_words) {
      new_space_words *= 2;
    }
    printf_if_debug_info("Reallocating spaces:\n");
    printf_if_debug_info("  requested words:      %" PRId64 "\n", requested_words);
    printf_if_debug_info("  current space words:  %" PRId64 "\n", cur_space_words);
    printf_if_debug_info("  new space words:      %" PRId64 "\n", new_space_words);
    printf_if_debug("  to_space begin:       %" PRId64 "\n", gc_tospace_begin);
    printf_if_debug("  to_space end:         %" PRId64 "\n", gc_tospace_end);
    printf_if_debug("  from_space begin:     %" PRId64 "\n", gc_fromspace_begin);
    printf_if_debug("  from_space end:       %" PRId64 "\n", gc_fromspace_end);
    printf_if_debug("  free_ptr:             %" PRId64 "\n", gc_free_ptr);

    // Reallocate to-space
    free(gc_tospace_begin);
    gc_tospace_begin = malloc(new_space_words * 8);
    gc_tospace_end = gc_tospace_begin + new_space_words;

    // Copy from-space to to-space and swap
    gc_copy_and_swap_spaces(stack_end);

    // Reallocate to-space
    free(gc_tospace_begin);
    gc_tospace_begin = malloc(new_space_words * 8);
    gc_tospace_end = gc_tospace_begin + new_space_words;
  }
  printf_if_debug_info("––––––––––––––––––––––––––––––––\n");
} 
// void print_int64(int64_t x, int64_t* sp, int64_t* fp) {
//     printf("PRINT %" PRId64 " \n", x);
//     // printf("CURRENT STACK START\n");
//     // for (int64_t* cur_p = gc_stack_begin - 1; cur_p >= sp; cur_p--) {
//     //   printf("[%" PRId64 "]: %" PRId64 "\n", cur_p, *cur_p);
//     // };
//     // printf("CURRENT STACK END\n");
//     // printf("PRINT END SP/FP: %lu %lu\n", (uint64_t)sp, (uint64_t)fp);
// }
// -- Continuations: Implementation ---------------------------------------------

int64_t* rt_capture_cont(int64_t* sp, int64_t* fp) {
  printf_if_debug_info("RT_CAPTURE START %lu\n", (uint64_t)sp);

  uint64_t stack_size = gc_stack_begin - sp;
  uint64_t num_elements = stack_size + CONT_SIZE;
  uint64_t req_words = num_elements + 1;

  printf_if_debug("sp: %lu  fp: %lu\n", sp, fp);
  printf_if_debug("gc_stack_begin: %lu  stack_size: %lu\n", (uint64_t)gc_stack_begin, stack_size);
  // printf_if_debug("%lu")
  if (gc_free_ptr + req_words >= gc_fromspace_end) {
    gc_collect(sp, req_words);
  }

  int64_t* cur_p = gc_free_ptr;
  gc_free_ptr += req_words;
  cur_p[0] = num_elements << 1;
  cur_p[1] = (uint64_t) sp;
  cur_p[2] = (uint64_t) fp;
  cur_p[3] = 0;
  cur_p[4] = stack_size << 1;

  memcpy(cur_p + 5, sp, stack_size << 3);

  printf_if_debug("Original stack: \n");
  for (int64_t* curr = gc_stack_begin - 1; curr >= sp; curr -= 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("Copied stack: \n");
  for (int64_t* curr = cur_p + 5; curr < cur_p + 5 + (stack_size); curr += 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug_info("RT_CAPTURE END %lu %lu\n", (uint64_t)cur_p, (uint64_t)cur_p[1]);
  return gc_add_ptr_tag(cur_p);
};


int64_t* rt_create_stack_trampoline(int64_t* current_sp, int64_t* cont) {
  int64_t* cont_t = gc_remove_ptr_tag(cont);
  int64_t* stored_sp = (int64_t*)cont_t[1]; 
  int64_t* low_sp = current_sp < stored_sp ? current_sp : stored_sp;
  printf_if_debug_info("CREATE_STACK_TRAMPOLINE: %lu %lu\n", (uint64_t)stored_sp, (uint64_t)current_sp);
  return low_sp;
}

int64_t* rt_invoke_cont(int64_t* cont, uint64_t arg) {
  cont = gc_remove_ptr_tag(cont);
  printf_if_debug_info("RT_INVOKE START %lu %lu\n", (uint64_t)cont, arg);
  uint64_t stack_size = cont[4] << 2;

  memcpy((int64_t*)cont[1], cont + 5, stack_size);

  printf_if_debug("Copied stack: \n");
  for (int64_t* curr = cont + 5; curr < cont + 5 + (stack_size >> 1); curr += 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("Original stack: \n");
  for (int64_t* curr = gc_stack_begin - 1; curr >= (int64_t*)cont[1]; curr -= 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  cont[3] = arg;
  printf_if_debug_info("RT_INVOKE END %lu\n", (uint64_t)cont);
  return cont;
}

int64_t* rt_capture_delimited_cont(int64_t* shift_fp, int64_t* shift_sp, int64_t* shift_ra) {
  printf_if_debug_info("RT_CAPTURE_DELIM START\n");
  int64_t *reset_delim = rt_reset_context->cur_boundary_sp;
  uint64_t stack_size = reset_delim - shift_fp;

  int64_t *prev_fp = shift_fp;
  int64_t *cur_fp = (int64_t*)*(shift_fp - 2);
  uint64_t nr_frames = 1;
  while (cur_fp < reset_delim) {
    nr_frames += 1;
    prev_fp = cur_fp;
    cur_fp = (int64_t*)*(prev_fp - 2);
  }

  // uint64_t num_elements = stack_size + ((sizeof(delimited_continuation) - 1) >> 3) + nr_frames + NR_CALLEE_SAVED;
  uint64_t num_elements = stack_size + DELIM_CONT_SIZE + nr_frames + NR_CALLEE_SAVED;
  uint64_t req_words = num_elements + 1;

  if (gc_free_ptr + req_words >= gc_fromspace_end) {
    gc_collect(shift_sp, req_words);
  }

  int64_t *cur_p = gc_free_ptr;
  gc_free_ptr += req_words;
  cur_p[0] = num_elements << 1;
  cur_p[1] = nr_frames << 1;
  cur_p[2] = (uint64_t)shift_ra;
  cur_p[3] = stack_size << 1;

  memcpy(cur_p + 4 + NR_CALLEE_SAVED, shift_fp, stack_size << 3);

  short i = 0;
  prev_fp = shift_fp;

  do {
      cur_fp = (int64_t *)*(prev_fp - 2);
      uint64_t cur_frame_size = (cur_fp - prev_fp) << 3;
      cur_p[4 + stack_size + nr_frames + NR_CALLEE_SAVED - ++i] = cur_frame_size;
      prev_fp = cur_fp;
  } while (cur_fp < reset_delim);

  printf_if_debug("Original stack: \n");
  for (int64_t* curr = reset_delim - 1; curr >= shift_fp; curr -= 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("Copied stack: \n");
  for (int64_t* curr = cur_p + 4 + NR_CALLEE_SAVED; curr < cur_p + 4 + stack_size + NR_CALLEE_SAVED; curr += 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("Frame sizes:\n");
  for (int64_t* curr = cur_p + 4 + stack_size + NR_CALLEE_SAVED; curr < cur_p + 4 + stack_size + nr_frames + NR_CALLEE_SAVED; curr += 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("CAPTURE DELIM: %lu %lu %lu %lu %lu %lu\n", (uint64_t) reset_delim, (uint64_t)shift_fp, (uint64_t)shift_ra, stack_size, (uint64_t)cur_p, cur_p[1]);
  printf_if_debug_info("RT_CAPTURE_DELIM END: %ld, %ld, %ld, %ld, %ld\n", cur_p, cur_p[0], cur_p[1], cur_p[2], cur_p[3]);
  return gc_add_ptr_tag(cur_p);
}

int64_t* rt_invoke_delimited_cont(int64_t* resume_loc, int64_t* cont, uint64_t arg, int64_t* sp, int64_t* fp, int64_t* c_fp, int64_t* c_fpfp) {
  // push new delimiter
  rt_push_reset_delimiter(fp, sp, resume_loc);

  printf_if_debug_info("INVOKE_DELIM_CONT START\n");
  printf_if_debug("%lu %lu %lu %lu %lu %lu %lu\n", (uint64_t)resume_loc, (uint64_t)cont, arg, (uint64_t)sp, (uint64_t)fp, (uint64_t)c_fp, (uint64_t)c_fpfp);
  printf_if_debug_info("%lu %lu %lu %lu\n", cont[1], cont[2], cont[3] << 2, arg);

  
  // restore stack
  uint64_t stack_size = cont[3] >> 1;
  int64_t* stack_bottom = c_fp;
  int64_t* from_addr = cont + DELIM_CONT_SIZE + 1 + NR_CALLEE_SAVED;
  memcpy(stack_bottom, from_addr, stack_size << 3);

  printf_if_debug("COPIED STACK:\n");
  for (int64_t* curr = from_addr; curr < from_addr + stack_size; curr++) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("RESTORED STACK:\n");
  for (int64_t* curr = c_fp; curr < c_fp + stack_size; curr++) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }

  printf_if_debug("STACK RESTORED\n");
  // restore frame pointers
  uint64_t nr_frames = cont[1] >> 1;
  from_addr += stack_size;
  int64_t* cur_sp = c_fp;
  uint64_t i = 0;
  while (i < nr_frames - 1) {
    uint64_t cur_frame_size = *(from_addr + nr_frames - i - 1);
    cur_sp += (cur_frame_size >> 3);
    int64_t* cur_fp = cur_sp + (*(from_addr + nr_frames - i - 2) >> 3);
    *(cur_sp - 2) = (uint64_t)cur_fp;
    i++;
  }
  uint64_t first_frame_size = (*from_addr) >> 3;
  cur_sp += first_frame_size;
  *(cur_sp - 2) = (uint64_t)fp;
  *(cur_sp - 1) = (uint64_t)resume_loc;


  uint64_t num_elements = 4;
  uint64_t req_words =  num_elements + 1;
  if (gc_free_ptr + req_words >= gc_fromspace_end) {
    gc_collect(c_fp, req_words);
  }

  int64_t* cur_p = gc_free_ptr;
  gc_free_ptr += req_words;
  cur_p[0] = num_elements << 1;
  cur_p[1] = (uint64_t)c_fp;
  cur_p[2] = (uint64_t)c_fpfp;
  cur_p[3] = cont[2];
  cur_p[4] = arg;
  printf_if_debug_info("INVOKE_DELIM_CONT END\n");
  return cur_p;
}

void rt_push_reset_delimiter(int64_t* reset_fp, int64_t* reset_sp, int64_t* ra) {
  struct reset_context *new_head = malloc(sizeof(struct reset_context));
  new_head->prev = rt_reset_context;
  new_head->cur_boundary_fp = reset_fp;
  new_head->cur_boundary_sp = reset_sp;
  new_head->cur_boundary_ra = ra;
  rt_reset_context = new_head;
  printf_if_debug_info("RT_PUSH_DELIM: %lu %lu %lu %lu\n", (uint64_t)reset_fp, (uint64_t)reset_sp, (uint64_t)ra, (uint64_t)rt_reset_context);
}

void rt_pop_reset_delimiter() {
  struct reset_context *new_head = rt_reset_context->prev;
  printf_if_debug_info("RT_POP_DELIM: %lu %lu %lu %lu\n", (uint64_t)rt_reset_context->cur_boundary_fp, (uint64_t)rt_reset_context->cur_boundary_ra, (uint64_t)rt_reset_context->prev, (uint64_t)rt_reset_context);
  free(rt_reset_context);
  rt_reset_context = new_head;
}

void rt_print_stack(int64_t* sp) {
  printf("CURRENT STACK START\n");
  for (int64_t* cur_p = gc_stack_begin - 1; cur_p >= sp; cur_p--) {
    printf("[%" PRId64 "]: %" PRId64 "\n", cur_p, *cur_p);
  }
  printf("CURRENT STACK END\n");
}

int64_t* rt_print_delimited_continuation(int64_t* cont) {
  int64_t* cont_copy = cont;
  cont = (uint64_t)cont & 1 ? gc_remove_ptr_tag(cont) : cont; 
  printf_if_debug("PRINT DELIMITED CONTINUATION\n");
  printf_if_debug("%lu %lu %lu %lu %lu\n", (uint64_t) cont, cont[0] >> 1, cont[1] >> 1, cont[2], cont[3] >> 1);
  for (int i = 1; i <= NR_CALLEE_SAVED; i++) {
    printf_if_debug("s%i: %lu\n", i, cont[3 + i]);
  }
  uint64_t stack_size = cont[3] >> 1;
  printf_if_debug("Copied stack: \n");
  for (int64_t* curr = cont + 4 + NR_CALLEE_SAVED; curr < cont + 4 + stack_size + NR_CALLEE_SAVED; curr += 1) {
    printf_if_debug("[%" PRId64 "]: %" PRId64 "\n", curr, *curr);
  }
  uint64_t nr_frames = cont[1] >> 1;
  printf_if_debug("Copied frames:\n");
  for (int64_t* curr = cont + 4 + stack_size + NR_CALLEE_SAVED; curr < cont + 4 + stack_size + NR_CALLEE_SAVED + nr_frames; curr++) {
    printf_if_debug("[%lu]: %lu\n", (uint64_t)curr, (uint64_t)*curr);
  }
  printf_if_debug("PRINT DELIMITED CONTINUATION END\n");
  return cont_copy;
}

// Tests ///////////////////////////////////////////////////////////////////////

// int64_t* fake_stack_begin;
// int64_t* fake_stack_cur;
// int64_t* fake_stack_end;
// 
// uint64_t next_element = 10000;
// 
// int64_t* alloc_tuple(uint64_t num_elements) {
//   printf_if_debug("\nAllocating tuple with %" PRIu64 " elements...\n", num_elements);
//   uint64_t num_words = num_elements + 1;
//   if (gc_free_ptr + num_words >= gc_fromspace_end) {
//     gc_collect(fake_stack_cur, num_words);
//   }
//   int64_t* t = gc_free_ptr;
//   gc_free_ptr += num_words;
//   t[0] = num_elements << 1;
//   for (uint64_t i = 0; i < num_elements; ++i) {
//     t[i+1] = (next_element + i) << 1;
//   }
//   next_element += 100;
//   return gc_add_ptr_tag(t);
// }
// 
// int main() {
//   uint64_t stack_size = 1024;
//   uint64_t heap_size = 8;
// 
//   int64_t* begin = malloc(stack_size * 8);
//   int64_t* end = begin + stack_size;
//   fake_stack_end = begin;
//   fake_stack_begin = end;
//   fake_stack_cur = fake_stack_begin;
// 
//   gc_init(fake_stack_begin, heap_size);
// 
//   for (uint64_t i = 0; i < 5; ++i) {
//     *(fake_stack_cur--) = i << 1; 
//   }
// 
//   for (uint64_t i = 0; i < 5; ++i) {
//     *(fake_stack_cur--) = (int64_t) alloc_tuple(2);
//   }
// }
