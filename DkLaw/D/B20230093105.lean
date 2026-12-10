import DkLaw.Basic

namespace DkLaw.D.B20230093105
open DkLaw

def law : Law :=
  ⟨"B20230093105", "/eli/lta/2023/931", "BEKH",
   "Bekendtgørelse for Færøerne om adgangen til at telefonere for indsatte, der udstår fængselsstraf eller forvaring i Færøerne Arrest (telefonbekendtgørelsen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "6", 1⟩, ⟨"§ 5, stk. 2", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 7, stk. 3", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230093105
