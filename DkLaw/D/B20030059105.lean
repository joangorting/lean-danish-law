import DkLaw.Basic

namespace DkLaw.D.B20030059105
open DkLaw

def law : Law :=
  ⟨"B20030059105", "/eli/lta/2003/591", "BEKH",
   "Bekendtgørelse om offentlige arkivalier og om offentlige arkivers virksomhed", "Arkivbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 13, stk. 4", "11", 2⟩, ⟨"§ 16", "11", 0⟩, ⟨"§ 21", "17", 0⟩, ⟨"§ 22", "10", 0⟩, ⟨"§ 22", "11", 1⟩, ⟨"§ 22", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030059105
