import DkLaw.Basic

namespace DkLaw.D.B20220011305
open DkLaw

def law : Law :=
  ⟨"B20220011305", "/eli/lta/2022/113", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om leveranceområde for lægemidler fra Den Kgl. Veterinær- og Landbohøjskoles apotek", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220011305
