import DkLaw.Basic

namespace DkLaw.D.B20190148105
open DkLaw

def law : Law :=
  ⟨"B20190148105", "/eli/lta/2019/1481", "BEKH",
   "Bekendtgørelse om fredningsbælter ved Fyn, inkl. de sydfynske øer (Ærø og Langeland)", "Fynsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "9", 1⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 11", "14", 3⟩, ⟨"§ 11", "15", 0⟩, ⟨"§ 12", "8", 2⟩, ⟨"§ 12", "9", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "14", 3⟩, ⟨"§ 12", "15", 0⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 2", "8", 2⟩, ⟨"§ 13, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 15", "2", 0⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 1", "8", 1⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190148105
