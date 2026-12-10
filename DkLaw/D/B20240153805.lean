import DkLaw.Basic

namespace DkLaw.D.B20240153805
open DkLaw

def law : Law :=
  ⟨"B20240153805", "/eli/lta/2024/1538", "BEKH",
   "Bekendtgørelse om anmeldelse og godkendelse af spildevandsforsyningsselskabers betalingsvedtægter og vandafledningsbidrag m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 7, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 8", "5", 2⟩, ⟨"§ 8", "5", 4⟩, ⟨"§ 9, stk. 4", "3", 0⟩, ⟨"§ 9, stk. 4", "17", 0⟩, ⟨"§ 9, stk. 5", "13", 0⟩, ⟨"§ 9, stk. 5", "10", 2⟩, ⟨"§ 9, stk. 5", "10", 3⟩, ⟨"§ 9, stk. 6", "9", 2⟩, ⟨"§ 9, stk. 6", "9", 3⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 7", "11", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 2", "9", 3⟩, ⟨"§ 10, stk. 3", "9", 4⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 5", "11", 1⟩, ⟨"§ 12, stk. 6", "11", 1⟩, ⟨"§ 13", "9", 4⟩, ⟨"§ 13", "10", 3⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "5", 1⟩, ⟨"§ 19, stk. 1", "5", 3⟩, ⟨"§ 19, stk. 1", "9", 1⟩, ⟨"§ 19, stk. 1", "9", 2⟩, ⟨"§ 19, stk. 1", "9", 3⟩, ⟨"§ 19, stk. 1", "10", 1⟩, ⟨"§ 19, stk. 1", "10", 2⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240153805
