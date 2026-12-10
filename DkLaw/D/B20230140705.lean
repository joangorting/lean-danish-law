import DkLaw.Basic

namespace DkLaw.D.B20230140705
open DkLaw

def law : Law :=
  ⟨"B20230140705", "/eli/lta/2023/1407", "BEKH",
   "Bekendtgørelse om erhvervsmæssig rådgivning og bistand i forbindelse med køb af fast ejendom", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "5", 1⟩, ⟨"§ 12", "5", 2⟩, ⟨"§ 12", "5", 3⟩, ⟨"§ 12", "5", 5⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230140705
