import DkLaw.Basic

namespace DkLaw.D.B20150120605
open DkLaw

def law : Law :=
  ⟨"B20150120605", "/eli/lta/2015/1206", "BEKH",
   "Bekendtgørelse om særlige pligter for fremstillere, leverandører og importører m.v. af stoffer og materialer til brug i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 7", "16", 0⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 13", "9", 1⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "17", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 15, stk. 2", "9", 1⟩, ⟨"§ 19, stk. 1", "1", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22", "2", 5⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25, stk. 1", "9", 1⟩, ⟨"§ 25, stk. 1", "9", 2⟩, ⟨"§ 25, stk. 1", "10", 0⟩, ⟨"§ 25, stk. 1", "12", 0⟩, ⟨"§ 25, stk. 1", "13", 0⟩, ⟨"§ 25, stk. 1", "16", 0⟩, ⟨"§ 25, stk. 1", "17", 1⟩, ⟨"§ 25, stk. 1", "18", 0⟩, ⟨"§ 25, stk. 1", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 22", "§ 2, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150120605
