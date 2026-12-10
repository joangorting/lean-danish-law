import DkLaw.Basic

namespace DkLaw.D.B19640004705
open DkLaw

def law : Law :=
  ⟨"B19640004705", "/eli/lta/1964/47", "BEKH",
   "Bekendtgørelse vedrørende loven om Arbejdsmarkedets Tillægspension. (Om ordningens ikrafttræden.)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 17", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19640004705
