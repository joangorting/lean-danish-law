import DkLaw.Basic

namespace DkLaw.D.B20230143705
open DkLaw

def law : Law :=
  ⟨"B20230143705", "/eli/lta/2023/1437", "BEKH",
   "Bekendtgørelse om afgift af lønsum m.v.", "Lønsumsafgiftsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 4, stk. 7", "4", 6⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 10", "2", 3⟩, ⟨"§ 10", "3", 1⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 10", "4", 3⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 11, stk. 4", "4", 6⟩, ⟨"§ 11, stk. 4", "17", 1⟩, ⟨"§ 11, stk. 5", "4", 6⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 4", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230143705
