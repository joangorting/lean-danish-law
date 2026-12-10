import DkLaw.Basic

namespace DkLaw.D.B20030017405
open DkLaw

def law : Law :=
  ⟨"B20030017405", "/eli/lta/2003/174", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse nr. 708 af 25. juli 1996 om krav til elektromagnetisk kompatibilitet for visse køretøjer m.v. og bekendtgørelse nr. 1002 af 15. december 1999 om krav til ", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030017405
