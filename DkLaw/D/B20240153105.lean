import DkLaw.Basic

namespace DkLaw.D.B20240153105
open DkLaw

def law : Law :=
  ⟨"B20240153105", "/eli/lta/2024/1531", "BEKH",
   "Bekendtgørelse om den regnskabsmæssige adskillelse mellem DR's, TV 2 DANMARK A/S' og de regionale TV 2-virksomheders public service-virksomhed og anden virksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "14", 3⟩, ⟨"§ 2, stk. 6", "33", 3⟩, ⟨"§ 2, stk. 6", "33", 4⟩, ⟨"§ 3, stk. 2", "12", 2⟩, ⟨"§ 3, stk. 2", "31", 4⟩, ⟨"§ 3, stk. 2", "38 a", 0⟩, ⟨"§ 3, stk. 3", "14", 0⟩, ⟨"§ 3, stk. 3", "33", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 6", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 5", "§ 14", "missing_para"⟩, ⟨"§ 2, stk. 6", "§ 33", "missing_para"⟩, ⟨"§ 2, stk. 6", "§ 33", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 31", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 38 a", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 14", "missing_para"⟩, ⟨"§ 3, stk. 3", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240153105
