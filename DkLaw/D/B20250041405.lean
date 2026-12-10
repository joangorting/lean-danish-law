import DkLaw.Basic

namespace DkLaw.D.B20250041405
open DkLaw

def law : Law :=
  ⟨"B20250041405", "/eli/lta/2025/414", "BEKH",
   "Bekendtgørelse om stillingsstruktur for undervisere ved videregående uddannelser på erhvervsakademier, professionshøjskoler, Danmarks Medie- og Journalisthøjskole og maritime uddannelsesinstitutioner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250041405
