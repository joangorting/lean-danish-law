import DkLaw.Basic

namespace DkLaw.D.B20220107805
open DkLaw

def law : Law :=
  ⟨"B20220107805", "/eli/lta/2022/1078", "BEKH",
   "Bekendtgørelse om fremgangsmåderne ved indgåelse af kontrakter inden for vand- og energiforsyning, transport samt posttjenester", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 11, stk. 1", "134 a", 0⟩, ⟨"§ 11, stk. 1", "135", 0⟩, ⟨"§ 11, stk. 1", "137", 0⟩, ⟨"§ 11, stk. 1", "138", 0⟩, ⟨"§ 11, stk. 1", "177", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 1", "§ 134 a", "missing_para"⟩, ⟨"§ 11, stk. 1", "§ 135", "missing_para"⟩, ⟨"§ 11, stk. 1", "§ 137", "missing_para"⟩, ⟨"§ 11, stk. 1", "§ 138", "missing_para"⟩, ⟨"§ 11, stk. 1", "§ 177", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220107805
