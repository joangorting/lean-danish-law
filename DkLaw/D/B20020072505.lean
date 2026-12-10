import DkLaw.Basic

namespace DkLaw.D.B20020072505
open DkLaw

def law : Law :=
  ⟨"B20020072505", "/eli/lta/2002/725", "BEKH",
   "Bekendtgørelse for Færøerne om adgang til medlemskab af en fondsbørs for andre end værdipapirhandlere og Danmarks Nationalbank", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020072505
