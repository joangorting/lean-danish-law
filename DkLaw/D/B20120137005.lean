import DkLaw.Basic

namespace DkLaw.D.B20120137005
open DkLaw

def law : Law :=
  ⟨"B20120137005", "/eli/lta/2012/1370", "BEKH",
   "Bekendtgørelse om beskatningen af pensionsordninger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 7, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)))) "3" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf)) "35" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ (.node .leaf "39" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 1, []⟩ (.node (.node .leaf "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 12, stk. 2", "11", 4⟩, ⟨"§ 12, stk. 2", "38", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 20, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 3", "19", 2⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23", "22", 3⟩, ⟨"§ 23", "22", 1⟩, ⟨"§ 24, stk. 5", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 26, stk. 2", "27", 0⟩, ⟨"§ 26, stk. 2", "30", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 32", "31", 2⟩, ⟨"§ 41", "40", 0⟩, ⟨"§ 42", "2", 0⟩, ⟨"§ 42", "4", 0⟩, ⟨"§ 42", "5", 0⟩, ⟨"§ 42", "6", 0⟩, ⟨"§ 42", "7", 0⟩, ⟨"§ 42", "8", 2⟩, ⟨"§ 42", "9", 1⟩, ⟨"§ 42", "9", 2⟩, ⟨"§ 42", "10", 1⟩, ⟨"§ 42", "10", 2⟩, ⟨"§ 42", "10", 3⟩, ⟨"§ 42", "10", 4⟩, ⟨"§ 42", "10", 5⟩, ⟨"§ 42", "11", 1⟩, ⟨"§ 42", "12", 0⟩, ⟨"§ 42", "13", 0⟩, ⟨"§ 42", "14", 1⟩, ⟨"§ 42", "15", 1⟩, ⟨"§ 42", "16", 2⟩, ⟨"§ 42", "16", 3⟩, ⟨"§ 42", "17", 0⟩, ⟨"§ 42", "18", 0⟩, ⟨"§ 42", "21", 0⟩, ⟨"§ 42", "22", 1⟩, ⟨"§ 42", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120137005
