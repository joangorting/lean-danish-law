import DkLaw.Basic

namespace DkLaw.D.A19862300114
open DkLaw

def law : Law :=
  ⟨"A19862300114", "/eli/retsinfo/1986/23001", "DSKH",
   "Datasammenskrivning af lov om Danmarks Nationalbank (* 1)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "33", 0⟩, ⟨"§ 5", "4 b", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 25", "9", 0⟩, ⟨"§ 29", "2", 0⟩, ⟨"§ 29", "27", 0⟩, ⟨"§ 30", "4 c", 0⟩, ⟨"§ 31", "27", 0⟩, ⟨"§ 32", "14", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 4 b", "missing_para"⟩, ⟨"§ 30", "§ 4 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19862300114
