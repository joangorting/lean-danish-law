import DkLaw.Basic

namespace DkLaw.D.B20160144105
open DkLaw

def law : Law :=
  ⟨"B20160144105", "/eli/lta/2016/1441", "BEKH",
   "Bekendtgørelse om en ordning for økonomisk risikoafdækning i forbindelse med geotermiboringer", "Geotermiordningen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 7", "14", 0⟩, ⟨"§ 9", "6", 1⟩, ⟨"§ 11, stk. 4", "4", 0⟩, ⟨"§ 11, stk. 4", "6", 0⟩, ⟨"§ 11, stk. 5", "4", 0⟩, ⟨"§ 11, stk. 5", "6", 0⟩, ⟨"§ 15, stk. 2", "13", 0⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17", "4", 0⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 18", "15", 0⟩, ⟨"§ 18", "15", 2⟩, ⟨"§ 21, stk. 2", "4", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 23, stk. 3", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160144105
