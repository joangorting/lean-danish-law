import DkLaw.Basic

namespace DkLaw.D.B20030113905
open DkLaw

def law : Law :=
  ⟨"B20030113905", "/eli/lta/2003/1139", "BEKH",
   "Bekendtgørelse om EØF-typegodkendelse og -verifikation (Fælles bestemmelser om måleinstrumenter samt om måletekniske kontrolmetoder)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 12, stk. 4", "5", 0⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13", "5", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 1", "12", 3⟩, ⟨"§ 14, stk. 3", "5", 0⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 4", "5", 0⟩, ⟨"§ 15, stk. 5", "5", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 2", "5", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 2", "11", 0⟩, ⟨"§ 24, stk. 2", "14", 0⟩, ⟨"§ 24, stk. 2", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030113905
