import DkLaw.Basic

namespace DkLaw.D.B20130131405
open DkLaw

def law : Law :=
  ⟨"B20130131405", "/eli/lta/2013/1314", "BEKH",
   "Bekendtgørelse om stiftsråds og provstiudvalgs medvirken ved ansættelse i provstestillinger m.m.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 7, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 17, stk. 7", "17", 2⟩, ⟨"§ 17, stk. 7", "17", 3⟩, ⟨"§ 17, stk. 7", "17", 4⟩, ⟨"§ 17, stk. 7", "17", 5⟩, ⟨"§ 17, stk. 7", "17", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130131405
