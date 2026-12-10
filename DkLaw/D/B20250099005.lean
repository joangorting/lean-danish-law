import DkLaw.Basic

namespace DkLaw.D.B20250099005
open DkLaw

def law : Law :=
  ⟨"B20250099005", "/eli/lta/2025/990", "BEKH",
   "Bekendtgørelse om krav til offentligt tilgængelig infrastruktur for alternative drivmidler m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 8, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "7", 1⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 7", "7", 1⟩, ⟨"§ 7, stk. 8", "7", 1⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 3⟩, ⟨"§ 9, stk. 1", "7", 4⟩, ⟨"§ 9, stk. 1", "7", 5⟩, ⟨"§ 9, stk. 1", "7", 6⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "7", 1⟩, ⟨"§ 10, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "7", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 2", "9", 2⟩, ⟨"§ 13, stk. 2", "10", 2⟩, ⟨"§ 13, stk. 2", "11", 2⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "15", 3⟩, ⟨"§ 16, stk. 1", "15", 4⟩, ⟨"§ 16, stk. 1", "15", 5⟩, ⟨"§ 16, stk. 1", "15", 6⟩, ⟨"§ 16, stk. 1", "15", 7⟩, ⟨"§ 16, stk. 1", "15", 8⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "15", 3⟩, ⟨"§ 17, stk. 1", "15", 4⟩, ⟨"§ 17, stk. 1", "15", 5⟩, ⟨"§ 17, stk. 1", "15", 6⟩, ⟨"§ 17, stk. 1", "15", 7⟩, ⟨"§ 17, stk. 1", "15", 8⟩, ⟨"§ 17, stk. 2", "16", 2⟩, ⟨"§ 18, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250099005
