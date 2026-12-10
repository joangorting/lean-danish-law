import DkLaw.Basic

namespace DkLaw.D.B20260061005
open DkLaw

def law : Law :=
  ⟨"B20260061005", "/eli/lta/2026/610", "BEKH",
   "Bekendtgørelse om udstedelse af administrative bødeforelæg for visse overtrædelser af anmeldepligten til Registret for Udenlandske Tjenesteydere (RUT)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "7 a", 1⟩, ⟨"§ 3, stk. 1", "7 a", 2⟩, ⟨"§ 3, stk. 1", "7 a", 3⟩, ⟨"§ 3, stk. 1", "7 a", 7⟩, ⟨"§ 3, stk. 1", "10 a", 1⟩, ⟨"§ 3, stk. 1", "7 d", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 7 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 7 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 7 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 7 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 10 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 7 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260061005
