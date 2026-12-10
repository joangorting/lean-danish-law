import DkLaw.Basic

namespace DkLaw.D.B20220079405
open DkLaw

def law : Law :=
  ⟨"B20220079405", "/eli/lta/2022/794", "BEKH",
   "Bekendtgørelse om forretningsorden for Valgnævnet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "12 a", 2⟩, ⟨"§ 1", "11 a", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 3", "1", 0⟩, ⟨"§ 11, stk. 4", "1", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 12 a", "missing_para"⟩, ⟨"§ 1", "§ 11 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220079405
