import DkLaw.Basic

namespace DkLaw.D.B20180036105
open DkLaw

def law : Law :=
  ⟨"B20180036105", "/eli/lta/2018/361", "BEKH",
   "Bekendtgørelse for Grønland om gennemførelse af Europa-Kommissionens delegerede forordning (EU) 2015/61 af 10. oktober 2014 om supplerende regler til forordning (EU) nr. 575/2013 for så vidt angår lik", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180036105
