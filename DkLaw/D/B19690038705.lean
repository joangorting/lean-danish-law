import DkLaw.Basic

namespace DkLaw.D.B19690038705
open DkLaw

def law : Law :=
  ⟨"B19690038705", "/eli/lta/1969/387", "BEKH",
   "Bekendtgørelse om forskrifter for maskinanlæg m.v. i skibe", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf))) "41" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf)) "47" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "43", 0⟩, ⟨"§ 1", "19", 0⟩, ⟨"§ 1", "11", 0⟩, ⟨"§ 1", "66", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "47", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "18", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 35", "10", 0⟩, ⟨"§ 35", "34", 0⟩, ⟨"§ 35", "36", 0⟩, ⟨"§ 35", "39", 0⟩, ⟨"§ 42", "35", 0⟩, ⟨"§ 42", "40", 0⟩, ⟨"§ 44", "6", 0⟩, ⟨"§ 44", "18", 0⟩, ⟨"§ 46", "47", 0⟩, ⟨"§ 47", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 66", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19690038705
