import DkLaw.Basic

namespace DkLaw.D.B20150071405
open DkLaw

def law : Law :=
  ⟨"B20150071405", "/eli/lta/2015/714", "BEKH",
   "Bekendtgørelse om budget- og bevillingsmæssige forhold og energieffektivisering ved institutioner for almengymnasiale uddannelser og almen voksenuddannelse og institutioner for erhvervsrettet uddannel", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 5", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150071405
