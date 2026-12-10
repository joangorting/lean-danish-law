import DkLaw.Basic

namespace DkLaw.D.B19950116305
open DkLaw

def law : Law :=
  ⟨"B19950116305", "/eli/lta/1995/1163", "BEKH",
   "Bekendtgørelse om måling af svovl", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 4, stk. 1", "33", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 11", "10", 2⟩, ⟨"§ 11", "10", 3⟩, ⟨"§ 11", "10", 4⟩, ⟨"§ 13, stk. 2", "1", 2⟩, ⟨"§ 13, stk. 2", "1", 3⟩, ⟨"§ 13, stk. 2", "1", 4⟩, ⟨"§ 13, stk. 2", "2", 0⟩, ⟨"§ 13, stk. 2", "5", 2⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 2", "3", 2⟩, ⟨"§ 13, stk. 2", "3", 3⟩, ⟨"§ 13, stk. 2", "4", 1⟩, ⟨"§ 13, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 2", "10", 2⟩, ⟨"§ 13, stk. 2", "10", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950116305
