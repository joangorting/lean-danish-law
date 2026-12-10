import DkLaw.Basic

namespace DkLaw.D.B20210155505
open DkLaw

def law : Law :=
  ⟨"B20210155505", "/eli/lta/2021/1555", "BEKH",
   "Bekendtgørelse om nødpulje til store velgørende musikfestivaler, der er i risiko for at gå konkurs, som følge af restriktioner i forbindelse med håndtering af covid-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 8, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 13, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 2", "3", 4⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 3, stk. 5", "2", 0⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 6", "2", 0⟩, ⟨"§ 3, stk. 9", "2", 0⟩, ⟨"§ 3, stk. 9", "3", 8⟩, ⟨"§ 3, stk. 10", "2", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "3", 12⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 7, stk. 1", "3", 12⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 5⟩, ⟨"§ 9", "3", 8⟩, ⟨"§ 9", "3", 9⟩, ⟨"§ 9", "3", 10⟩, ⟨"§ 10, stk. 2", "3", 4⟩, ⟨"§ 11, stk. 3", "3", 8⟩, ⟨"§ 11, stk. 3", "3", 9⟩, ⟨"§ 11, stk. 3", "3", 7⟩, ⟨"§ 11, stk. 3", "2", 0⟩, ⟨"§ 12, stk. 3", "5", 4⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 8", "11", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210155505
