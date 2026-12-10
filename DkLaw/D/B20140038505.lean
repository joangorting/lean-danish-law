import DkLaw.Basic

namespace DkLaw.D.B20140038505
open DkLaw

def law : Law :=
  ⟨"B20140038505", "/eli/lta/2014/385", "BEKH",
   "Bekendtgørelse for Grønland om indførsel af animalske fødevarer med særlige restriktioner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 5, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "28", 1⟩, ⟨"§ 8", "28", 1⟩, ⟨"§ 10", "28", 1⟩, ⟨"§ 11", "28", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 16, stk. 2", "28", 1⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 17, stk. 1", "17", 4⟩, ⟨"§ 17, stk. 1", "17", 5⟩, ⟨"§ 26, stk. 1", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 29, stk. 1", "6", 0⟩, ⟨"§ 29, stk. 1", "11", 0⟩, ⟨"§ 29, stk. 1", "12", 1⟩, ⟨"§ 29, stk. 1", "12", 4⟩, ⟨"§ 29, stk. 1", "14", 1⟩, ⟨"§ 29, stk. 1", "16", 0⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 1", "22", 1⟩, ⟨"§ 29, stk. 1", "23", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 29, stk. 1", "26", 1⟩, ⟨"§ 29, stk. 1", "27", 0⟩, ⟨"§ 29, stk. 1", "13", 3⟩, ⟨"§ 29, stk. 1", "15", 3⟩, ⟨"§ 29, stk. 1", "28", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140038505
