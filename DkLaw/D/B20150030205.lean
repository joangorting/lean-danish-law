import DkLaw.Basic

namespace DkLaw.D.B20150030205
open DkLaw

def law : Law :=
  ⟨"B20150030205", "/eli/lta/2015/302", "BEKH",
   "Bekendtgørelse om arbejde med udvinding og efterforskning med henblik på udvinding af mineralske materialer i Grønland", "Minebekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 7, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf)))) "32" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 5, []⟩ .leaf) "34" ⟨"active", 4, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf)) "39" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 4, []⟩ .leaf) "41" ⟨"active", 3, []⟩ (.node (.node .leaf "42" ⟨"active", 6, []⟩ .leaf) "43" ⟨"active", 4, []⟩ .leaf))) "44" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 2, []⟩ .leaf) "47" ⟨"active", 1, []⟩ (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "50" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "23", 0⟩, ⟨"§ 1, stk. 3", "39", 0⟩, ⟨"§ 1, stk. 3", "46", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 10", "15", 0⟩, ⟨"§ 44, stk. 1", "3", 0⟩, ⟨"§ 49, stk. 2", "3", 0⟩, ⟨"§ 49, stk. 2", "7", 0⟩, ⟨"§ 49, stk. 2", "46", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150030205
