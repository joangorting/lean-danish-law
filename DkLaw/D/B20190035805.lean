import DkLaw.Basic

namespace DkLaw.D.B20190035805
open DkLaw

def law : Law :=
  ⟨"B20190035805", "/eli/lta/2019/358", "BEKH",
   "Bekendtgørelse om det danske program for social inklusion af de socialt dårligst stillede personer under Den Europæiske Fond for Bistand til de Socialt Dårligst Stillede (FEAD)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 4, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 4, []⟩ .leaf))) "41" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 5, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 5, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "15", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 12", "10", 2⟩, ⟨"§ 13, stk. 5", "9", 0⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 13, stk. 5", "13", 2⟩, ⟨"§ 16, stk. 2", "35", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "21", 0⟩, ⟨"§ 19, stk. 1", "24", 0⟩, ⟨"§ 34, stk. 2", "28", 0⟩, ⟨"§ 35, stk. 2", "35", 1⟩, ⟨"§ 35, stk. 3", "35", 1⟩, ⟨"§ 36", "35", 0⟩, ⟨"§ 36", "28", 3⟩, ⟨"§ 37, stk. 2", "38", 0⟩, ⟨"§ 39, stk. 3", "39", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190035805
