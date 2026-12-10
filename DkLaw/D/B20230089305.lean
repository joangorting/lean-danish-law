import DkLaw.Basic

namespace DkLaw.D.B20230089305
open DkLaw

def law : Law :=
  ⟨"B20230089305", "/eli/lta/2023/893", "BEKH",
   "Bekendtgørelse for Færøerne om fotografering og optagelse af fingeraftryk af indsatte i Færøerne Arrest (fotobekendtgørelsen)", "Fotobekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 12", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230089305
