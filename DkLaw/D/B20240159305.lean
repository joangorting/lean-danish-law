import DkLaw.Basic

namespace DkLaw.D.B20240159305
open DkLaw

def law : Law :=
  ⟨"B20240159305", "/eli/lta/2024/1593", "BEKH",
   "Bekendtgørelse for Færøerne om opkrævning af visse bøder, konfiskationsbeløb, sagsomkostninger m.v., afgørelse om udståelse af forvandlingsstraf for bøde samt klageadgang i sager om eftergivelse (bøde", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 3", "12", 1⟩, ⟨"§ 7, stk. 3", "12", 2⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 2", "12", 1⟩, ⟨"§ 11, stk. 2", "12", 2⟩, ⟨"§ 12, stk. 1", "6", 1⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 3", "6", 1⟩, ⟨"§ 12, stk. 3", "7", 1⟩, ⟨"§ 12, stk. 3", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240159305
