import DkLaw.Basic

namespace DkLaw.D.B20210205105
open DkLaw

def law : Law :=
  ⟨"B20210205105", "/eli/lta/2021/2051", "BEKH",
   "Bekendtgørelse om oplysninger om udgifter til sagkyndig bistand m.v. ved godtgørelse efter skatteforvaltningslovens kapitel 19", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 12, stk. 2", "2", 2⟩, ⟨"§ 12, stk. 2", "3", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210205105
