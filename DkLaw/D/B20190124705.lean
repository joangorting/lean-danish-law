import DkLaw.Basic

namespace DkLaw.D.B20190124705
open DkLaw

def law : Law :=
  ⟨"B20190124705", "/eli/lta/2019/1247", "BEKH",
   "Bekendtgørelse om kontrolforanstaltninger mod poliovirus og materiale, der potentielt indeholder infektiøst poliovirus", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "17", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 3⟩, ⟨"§ 10, stk. 1", "5", 4⟩, ⟨"§ 10, stk. 2", "5", 2⟩, ⟨"§ 10, stk. 2", "16", 0⟩, ⟨"§ 11, stk. 1", "12", 1⟩, ⟨"§ 11, stk. 1", "12", 2⟩, ⟨"§ 11, stk. 2", "17", 0⟩, ⟨"§ 12, stk. 3", "11", 1⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190124705
