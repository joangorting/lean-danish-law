import DkLaw.Basic

namespace DkLaw.D.B20010027605
open DkLaw

def law : Law :=
  ⟨"B20010027605", "/eli/lta/2001/276", "BEKH",
   "Bekendtgørelse om lægers og tandlægers pligt til at anmelde arbejdsbetingede lidelser og pludselige løfteskader til Det Grønlandske Nævn for Arbejdsskadesikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010027605
