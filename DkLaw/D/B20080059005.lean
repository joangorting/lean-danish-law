import DkLaw.Basic

namespace DkLaw.D.B20080059005
open DkLaw

def law : Law :=
  ⟨"B20080059005", "/eli/lta/2008/590", "BEKH",
   "Bekendtgørelse om gennemskueligheden af de økonomiske forbindelser mellem offentlige myndigheder og offentlige virksomheder og om den finansielle gennemskuelighed i bestemte virksomheder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 3", "3", 2⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 2", "7", 0⟩, ⟨"§ 5", "9", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 3, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080059005
