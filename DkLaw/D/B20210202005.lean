import DkLaw.Basic

namespace DkLaw.D.B20210202005
open DkLaw

def law : Law :=
  ⟨"B20210202005", "/eli/lta/2021/2020", "BEKH",
   "Bekendtgørelse om ansvar, opgaver og tilsyn i forbindelse med behandlingen af personoplysninger indeholdt i meddelelser og opbevaringen heraf i juridiske enheders digitale postkasse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 8, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2, stk. 1", "2 a", 5⟩, ⟨"§ 4, stk. 5", "2", 2⟩, ⟨"§ 4, stk. 5", "3", 1⟩, ⟨"§ 4, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 5", "4", 7⟩, ⟨"§ 4, stk. 6", "6", 0⟩, ⟨"§ 4, stk. 6", "10", 0⟩, ⟨"§ 4, stk. 6", "12", 0⟩, ⟨"§ 4, stk. 6", "9", 0⟩, ⟨"§ 4, stk. 6", "13", 0⟩, ⟨"§ 4, stk. 6", "8", 6⟩, ⟨"§ 6, stk. 3", "6", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 6", "13", 2⟩, ⟨"§ 9, stk. 1", "4", 7⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 3", "6", 0⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 13, stk. 1", "8", 6⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 3", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 2 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210202005
