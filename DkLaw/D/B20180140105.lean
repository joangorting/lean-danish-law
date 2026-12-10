import DkLaw.Basic

namespace DkLaw.D.B20180140105
open DkLaw

def law : Law :=
  ⟨"B20180140105", "/eli/lta/2018/1401", "BEKH",
   "Bekendtgørelse om påfyldning og vask m.v. af sprøjter til udbringning af plantebeskyttelsesmidler", "Vaskepladsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "3", 0⟩, ⟨"§ 5", "17", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "17", 1⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 2", "15", 0⟩, ⟨"§ 14, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 18", "14", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "8", 1⟩, ⟨"§ 22, stk. 1", "8", 2⟩, ⟨"§ 22, stk. 1", "8", 3⟩, ⟨"§ 22, stk. 1", "9", 0⟩, ⟨"§ 22, stk. 1", "17", 2⟩, ⟨"§ 22, stk. 1", "11", 0⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 1", "13", 1⟩, ⟨"§ 22, stk. 1", "12", 3⟩, ⟨"§ 22, stk. 1", "14", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "17", 1⟩, ⟨"§ 22, stk. 1", "17", 3⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180140105
