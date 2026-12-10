import DkLaw.Basic

namespace DkLaw.D.B19990007405
open DkLaw

def law : Law :=
  ⟨"B19990007405", "/eli/lta/1999/74", "BEKH",
   "Bekendtgørelse om E- og e-godkendelse af køretøjers indretning og udstyr mv.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 8", "7", 3⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 12", "2", 2⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 1⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "4", 2⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "6", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 16", "2", 2⟩, ⟨"§ 16", "3", 0⟩, ⟨"§ 16", "7", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "10", 0⟩, ⟨"§ 16", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990007405
