# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Summary
We learned how to implement state machines.

## Lab Questions

### Compare and contrast One Hot and Binary encodings
One hot uses on flipflop per state, so it has N flipflops, where N is the number of states.
Binary uses log2(N) flipflops.

### Which method did your team find easier, and why?
We preferred onehot over binary because with binary there are overlaps between the bits, which made the logic more complicated. 

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
Ideally you would always use binary as one hot uses significantly more memory, though binary may take more logic gates depending on the case.