import DkLaw.Basic

namespace DkLaw.D.A19240009130
open DkLaw

def law : Law :=
  ⟨"A19240009130", "/eli/lta/1924/91", "LOVH",
   "Lov om Indkvartering (* 1) (Indkvarteringsloven)", "Indkvarteringsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "13", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "13", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 13", "5", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 18", "2", 0⟩, ⟨"§ 18", "1", 0⟩, ⟨"§ 19", "20", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 23", "19", 0⟩, ⟨"§ 23", "20", 0⟩, ⟨"§ 24", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19240009130
