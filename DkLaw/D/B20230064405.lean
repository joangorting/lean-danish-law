import DkLaw.Basic

namespace DkLaw.D.B20230064405
open DkLaw

def law : Law :=
  ⟨"B20230064405", "/eli/lta/2023/644", "BEKH",
   "Bekendtgørelse om udpegning af virksomheder til at udføre afprøvning, officiel avlskontrol og officiel prøvetagning af planteformeringsmateriale", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 5", "1", 0⟩, ⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230064405
