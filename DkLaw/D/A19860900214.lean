import DkLaw.Basic

namespace DkLaw.D.A19860900214
open DkLaw

def law : Law :=
  ⟨"A19860900214", "/eli/retsinfo/1986/9002", "DSKH",
   "Datasammenskrivning af lov om indkvartering", "",
   (.node (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 18", "2", 0⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 19", "19", 0⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23", "19", 0⟩, ⟨"§ 23", "20", 0⟩, ⟨"§ 24", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18", "§ 2", "missing_para"⟩, ⟨"§ 19", "§ 20", "missing_para"⟩, ⟨"§ 23", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19860900214
