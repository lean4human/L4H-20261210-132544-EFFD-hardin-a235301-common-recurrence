-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.Recurrence.HardinA235301Recurrence

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro k n hk hn
  exact D5.S3.Combinatorics.TraceAvoidingArrays.Recurrence.HardinA235301Recurrence.hardin_a235301 k n hk hn
