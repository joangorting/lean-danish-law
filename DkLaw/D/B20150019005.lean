import DkLaw.Basic

namespace DkLaw.D.B20150019005
open DkLaw

def law : Law :=
  ⟨"B20150019005", "/eli/lta/2015/190", "BEKH",
   "Bekendtgørelse om indretning m.v. af trykbærende udstyr", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 6, stk. 7", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 5⟩, ⟨"§ 6, stk. 8", "6", 1⟩, ⟨"§ 6, stk. 8", "6", 2⟩, ⟨"§ 6, stk. 8", "6", 3⟩, ⟨"§ 6, stk. 8", "6", 4⟩, ⟨"§ 6, stk. 8", "6", 5⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 3", "6", 0⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150019005
