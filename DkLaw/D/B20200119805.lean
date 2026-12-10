import DkLaw.Basic

namespace DkLaw.D.B20200119805
open DkLaw

def law : Law :=
  ⟨"B20200119805", "/eli/lta/2020/1198", "BEKH",
   "Bekendtgørelse om supplerende dokumentationskrav ved forudgående aktørregistrering for så vidt angår visse toldkontingenter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200119805
