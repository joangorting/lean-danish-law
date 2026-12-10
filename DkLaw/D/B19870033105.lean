import DkLaw.Basic

namespace DkLaw.D.B19870033105
open DkLaw

def law : Law :=
  ⟨"B19870033105", "/eli/lta/1987/331", "BEKH",
   "Bekendtgørelse om indførelse af beskyttelsesforanstaltninger for visse tekstilvarer med oprindelse i visse tredjelande, som er overgået til fri omsætning i en anden EF-medlemsstat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19870033105
