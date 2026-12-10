import DkLaw.Basic

namespace DkLaw.D.B20090116905
open DkLaw

def law : Law :=
  ⟨"B20090116905", "/eli/lta/2009/1169", "BEKH",
   "Bekendtgørelse om erstatning og godtgørelse til indsatte i anstalter og pensioner og til dømte og prøveløsladte under udførelse af samfundstjeneste som følge af ulykkestilfælde m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "29", 1⟩, ⟨"§ 6", "36", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 29", "missing_para"⟩, ⟨"§ 6", "§ 36", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090116905
