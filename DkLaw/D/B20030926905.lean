import DkLaw.Basic

namespace DkLaw.D.B20030926905
open DkLaw

def law : Law :=
  ⟨"B20030926905", "/eli/retsinfo/2003/9269", "BEKH",
   "Teknisk forskrift om blindpassagerer i skibe", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 18", "3", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 18", "18", 2⟩, ⟨"§ 19, stk. 2", "18", 2⟩, ⟨"§ 19, stk. 2", "18", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18", "§ 18, stk. 2", "stk_out_of_range"⟩, ⟨"§ 19, stk. 2", "§ 18, stk. 2", "stk_out_of_range"⟩, ⟨"§ 19, stk. 2", "§ 18, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030926905
