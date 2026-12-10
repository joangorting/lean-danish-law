import DkLaw.Basic

namespace DkLaw.D.B20230068305
open DkLaw

def law : Law :=
  ⟨"B20230068305", "/eli/lta/2023/683", "BEKH",
   "Bekendtgørelse om pulje til løft af fritidspædagogikken i områder med høj andel af sårbare og udsatte børn", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "20", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 7", "5", 3⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "14", 0⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 7", "12", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 13", "5", 2⟩, ⟨"§ 13", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230068305
