import DkLaw.Basic

namespace DkLaw.D.B20170079805
open DkLaw

def law : Law :=
  ⟨"B20170079805", "/eli/lta/2017/798", "BEKH",
   "Bekendtgørelse om refusion af udgifter ved Arbejdstilsynets tilsyn og sagsbehandling m.v. i forbindelse med råstof- og vandkraftaktiviteter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5", "2", 3⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 7", "2", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170079805
