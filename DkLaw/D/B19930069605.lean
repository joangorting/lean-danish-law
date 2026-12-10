import DkLaw.Basic

namespace DkLaw.D.B19930069605
open DkLaw

def law : Law :=
  ⟨"B19930069605", "/eli/lta/1993/696", "BEKH",
   "Bekendtgørelse om pensionsadministration for tjenestemænd med statslig tjenestemandspension ansat som tjenestemænd i den primærkommunale folkeskole eller i den amtskommunale folkeskole m.v. senest 31.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 4", "7", 1⟩, ⟨"§ 10, stk. 3", "2", 0⟩, ⟨"§ 10, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930069605
