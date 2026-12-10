import DkLaw.Basic

namespace DkLaw.D.B19910049005
open DkLaw

def law : Law :=
  ⟨"B19910049005", "/eli/lta/1991/490", "BEKH",
   "Bekendtgørelse om udlæg for tvangsbøder efter skattekontrolloven, for visse bøder efter kildeskatteloven og for tilbagebetalingskrav efter lov om en børnefamilieydelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910049005
