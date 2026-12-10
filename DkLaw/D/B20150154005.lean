import DkLaw.Basic

namespace DkLaw.D.B20150154005
open DkLaw

def law : Law :=
  ⟨"B20150154005", "/eli/lta/2015/1540", "BEKH",
   "Bekendtgørelse om indretning m.v. af elevatorer og sikkerhedskomponenter til elevatorer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 5⟩, ⟨"§ 11, stk. 7", "11", 2⟩, ⟨"§ 11, stk. 7", "11", 3⟩, ⟨"§ 11, stk. 7", "11", 4⟩, ⟨"§ 11, stk. 7", "11", 5⟩, ⟨"§ 11, stk. 8", "11", 1⟩, ⟨"§ 11, stk. 8", "11", 2⟩, ⟨"§ 11, stk. 8", "11", 3⟩, ⟨"§ 11, stk. 8", "11", 4⟩, ⟨"§ 11, stk. 8", "11", 5⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150154005
