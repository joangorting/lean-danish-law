import DkLaw.Basic

namespace DkLaw.D.B20080076305
open DkLaw

def law : Law :=
  ⟨"B20080076305", "/eli/lta/2008/763", "BEKH",
   "Bekendtgørelse om lufttransport af farligt gods", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)))) "30" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf))) "41" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 15", "16", 0⟩, ⟨"§ 15", "17", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 29", "16", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 41, stk. 1", "39", 0⟩, ⟨"§ 41, stk. 1", "40", 0⟩, ⟨"§ 43, stk. 1", "6", 0⟩, ⟨"§ 43, stk. 2", "7", 0⟩, ⟨"§ 44", "3", 3⟩, ⟨"§ 44", "4", 1⟩, ⟨"§ 44", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080076305
