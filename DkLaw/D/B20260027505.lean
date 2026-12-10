import DkLaw.Basic

namespace DkLaw.D.B20260027505
open DkLaw

def law : Law :=
  ⟨"B20260027505", "/eli/lta/2026/275", "BEKH",
   "Bekendtgørelse om opkrævning af visse bøder, offerbidrag, konfiskationsbeløb, sagsomkostninger m.v. samt afgørelse om udståelse af forvandlingsstraf for bøde (bødebekendtgørelsen)", "Bødebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 9, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "7", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "7", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5, stk. 8", "5", 7⟩, ⟨"§ 5, stk. 9", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "7", 2⟩, ⟨"§ 6, stk. 1", "7", 3⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "5", 7⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "5", 9⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 3", "4", 1⟩, ⟨"§ 8, stk. 3", "7", 3⟩, ⟨"§ 9, stk. 3", "15", 1⟩, ⟨"§ 9, stk. 3", "15", 2⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 2", "15", 1⟩, ⟨"§ 14, stk. 2", "15", 2⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 3", "9", 1⟩, ⟨"§ 15, stk. 4", "14", 1⟩, ⟨"§ 16, stk. 3", "5", 9⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260027505
