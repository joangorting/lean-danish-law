import DkLaw.Basic

namespace DkLaw.D.B20240031705
open DkLaw

def law : Law :=
  ⟨"B20240031705", "/eli/lta/2024/317", "BEKH",
   "Bekendtgørelse for Grønland om registrering af faderskab og medmoderskab i forbindelse med barnets fødsel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "18", 0⟩, ⟨"§ 5, stk. 1", "18", 0⟩, ⟨"§ 7, stk. 1", "18", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "17", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "17", 0⟩, ⟨"§ 11, stk. 2", "18", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "18", 0⟩, ⟨"§ 12, stk. 2", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 3⟩, ⟨"§ 13, stk. 1", "18", 0⟩, ⟨"§ 13, stk. 2", "11", 2⟩, ⟨"§ 13, stk. 2", "11", 3⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 15", "17", 0⟩, ⟨"§ 16", "11", 0⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 16", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240031705
